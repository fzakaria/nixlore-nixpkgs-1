From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages.mtcnn: init at 0.1.1; python3Packages.retinaface: init at 0.0.17; python3Packages.deepface: init at 0.0.92; python3Packages.tf-keras: fix dependencies
Date: Thu, 01 Aug 2024 11:12:29 +0000
Message-ID: <331179.rc1699968097@nixpkgs.nixlore.dev>
In-Reply-To: <331179.patch.7a22485731a0@nixpkgs.nixlore.dev>
References: <331179@nixpkgs.nixlore.dev> <331179.patch.7a22485731a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331179#discussion_r1699968097
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/retinaface/default.nix b/pkgs/development/python-modules/retinaface/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  disabledTestPaths = [
> +    "tests/test_actions.py"
> +    "tests/test_align_first.py"
> +    "tests/test_expand_face_area.py"
> +  ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
