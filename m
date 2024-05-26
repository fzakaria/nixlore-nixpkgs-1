From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.15.1 -> 0.17.0
Date: Sun, 26 May 2024 07:12:09 +0000
Message-ID: <314728.rc1615073433@nixpkgs.nixlore.dev>
In-Reply-To: <314728.rc1614989970@nixpkgs.nixlore.dev>
References: <314728@nixpkgs.nixlore.dev> <314728.rc1614989970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314728#discussion_r1615073433
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/package.nix b/pkgs/by-name/xo/xonsh/package.nix
> @@ -1,23 +1,114 @@
> [...]
> +      # fails on sandbox
> +      "test_colorize_file"
> +      "test_loading_correctly"
> +      "test_no_command_path_completion"
> +      "test_bsd_man_page_completions"
> +      "test_xonsh_activator"
> +      "test_subproc_output_format"
> +      "test_raise_subproc_error_with_show_traceback"

`test_subproc_output_format` is marked as a flaky test. Disabling all the flaky tests now.
