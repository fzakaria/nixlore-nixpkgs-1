From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Better `pkgs/by-name` errors, minor fixes and improvements
Date: Fri, 01 Mar 2024 05:46:27 +0000
Message-ID: <290743.rc1508508412@nixpkgs.nixlore.dev>
In-Reply-To: <290743.rc1503235474@nixpkgs.nixlore.dev>
References: <290743@nixpkgs.nixlore.dev> <290743.rc1503235474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290743#discussion_r1508508412
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/main.rs b/pkgs/test/nixpkgs-check-by-name/src/main.rs
> @@ -77,34 +73,67 @@ fn main() -> ExitCode {
> [...]
> +            Ok(false)
> +        }
> +        (Failure(_), Success(_)) => {
> +            // Base branch fails, but the PR fixes it
> +            writeln!(
> +                error_writer,
> +                "{}",
> +                "The base branch was broken, but this PR fixes it, nice job!".green()

The Ernest Hemingway option is to always use periods. 

Semicolons are the cheater's way out of a comma splice; since they act as a both a period and a comma, one can replace the splicing comma with a semicolon with no other edits, and the "flow" intention of using the comma is preserved.

But all sorts of edits are possible, and this is a fine one. 🍶
