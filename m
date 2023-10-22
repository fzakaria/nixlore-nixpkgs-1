From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: add `wait_for_qmp_event`
Date: Sun, 22 Oct 2023 16:45:55 +0000
Message-ID: <262772.rc1367935378@nixpkgs.nixlore.dev>
In-Reply-To: <262772.patch.1196ae6e6bdc@nixpkgs.nixlore.dev>
References: <262772@nixpkgs.nixlore.dev> <262772.patch.1196ae6e6bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262772#discussion_r1367935378
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -740,6 +740,67 @@ def wait_for_shutdown(self) -> None:
> [...]
> +                    return False
> +
> +                if target[k] != v:
> +                    return False
> +
> +            return True
> +
> +        while True:

Maybe timeout
