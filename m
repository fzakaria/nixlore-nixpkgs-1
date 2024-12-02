From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writableDirWrapper: init
Date: Mon, 02 Dec 2024 15:58:17 +0000
Message-ID: <361114.rc1866110888@nixpkgs.nixlore.dev>
In-Reply-To: <361114.r2473112944@nixpkgs.nixlore.dev>
References: <361114@nixpkgs.nixlore.dev> <361114.r2473112944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361114#discussion_r1866110888
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writable-dir-wrapper/default.nix b/pkgs/build-support/writable-dir-wrapper/default.nix
> @@ -0,0 +1,186 @@
> [...]
> +    '';
> +  }
> +  ```
> +
> +  When built and run, this should output:
> +  ```console
> +  SGVsbG8gd29ybGQhCg==
> +  ```

Could you add a test for this? For an example, take a look at `pkgs/test/replace-vars/` and commit b0b3172fb40939e657e02bf98b1f7e5b17f4a2e8 for when I did this for the `replaceVars` build support helper.
