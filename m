From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.waste_collection_schedule: init at 1.44.0
Date: Tue, 12 Dec 2023 06:44:38 +0000
Message-ID: <273717.rc1423499445@nixpkgs.nixlore.dev>
In-Reply-To: <273717.patch.969f3a45ab54@nixpkgs.nixlore.dev>
References: <273717@nixpkgs.nixlore.dev> <273717.patch.969f3a45ab54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273717#discussion_r1423499445
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icalevents/default.nix b/pkgs/development/python-modules/icalevents/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  disabledTests = [
> +    # Makes HTTP calls
> +    "test_events_url"
> +    "test_events_async_url"
> +  ];
> +
> +  pythonImportsCheck = ["icalevents"];

```suggestion
  pythonImportsCheck = [ "icalevents" ];
```
