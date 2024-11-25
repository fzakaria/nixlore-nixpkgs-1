From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] datadog-agent: 7.50.3 -> 7.56.2
Date: Mon, 25 Nov 2024 09:31:03 +0000
Message-ID: <358927.rc1856226626@nixpkgs.nixlore.dev>
In-Reply-To: <358927.patch.5121d2de488b@nixpkgs.nixlore.dev>
References: <358927@nixpkgs.nixlore.dev> <358927.patch.5121d2de488b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358927#discussion_r1856226626
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
> @@ -37,19 +38,20 @@ let
> [...]
> +               then "sha256-3Piq5DPMTZUEjqNkw5HZY25An2kATX6Jac9unQfZnZc="
> +               else "sha256-FR0Et3DvjJhbYUPy9mpN0QCJ7QDU4VRZFUTL0J1FSXw=";
>  
>    subPackages = [
>      "cmd/agent"
>      "cmd/cluster-agent"
>      "cmd/dogstatsd"
> -    "cmd/py-launcher"

this command appears to have been removed
