From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.waste_collection_schedule: init at 1.44.0
Date: Tue, 12 Dec 2023 06:47:00 +0000
Message-ID: <273717.rc1423502052@nixpkgs.nixlore.dev>
In-Reply-To: <273717.patch.969f3a45ab54@nixpkgs.nixlore.dev>
References: <273717@nixpkgs.nixlore.dev> <273717.patch.969f3a45ab54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273717#discussion_r1423502052
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icalevents/default.nix b/pkgs/development/python-modules/icalevents/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pytestCheckHook,
> +  poetry-core,
> +  datetime,
> +  httplib2,
> +  icalendar,
> +  python-dateutil,
> +  pytz,
> +}:

```suggestion
{ lib
, buildPythonPackage
, fetchFromGitHub
, pythonOlder
, pytestCheckHook
, poetry-core
, datetime
, httplib2
, icalendar
, python-dateutil
, pytz
}:

```
