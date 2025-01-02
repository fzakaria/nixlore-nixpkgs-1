From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: Add support for Yoto custom component
Date: Thu, 02 Jan 2025 14:34:01 +0000
Message-ID: <368833.rc1900937582@nixpkgs.nixlore.dev>
In-Reply-To: <368833.rc1900141851@nixpkgs.nixlore.dev>
References: <368833@nixpkgs.nixlore.dev> <368833.rc1900141851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368833#discussion_r1900937582
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yoto-api/default.nix b/pkgs/development/python-modules/yoto-api/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    pytz
> +    requests
> +    paho-mqtt
> +  ];
> +

Hello @mweinelt,
yes, all of them. There are only two test modules and all the tests need authentication to the Yoto API:
- https://github.com/cdnninja/yoto_api/tree/master/tests

I've added the `pythonImportsCheck` and I've set the `doCheck` to `false`.

Thanks for the review!
