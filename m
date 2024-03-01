From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] compiler-explorer: init at 10723
Date: Fri, 01 Mar 2024 15:00:46 +0000
Message-ID: <290706.rc1509126565@nixpkgs.nixlore.dev>
In-Reply-To: <290706.rc1508892316@nixpkgs.nixlore.dev>
References: <290706@nixpkgs.nixlore.dev> <290706.rc1508892316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706#discussion_r1509126565
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compiler-explorer/cfg/utils.nix b/pkgs/by-name/co/compiler-explorer/cfg/utils.nix
> @@ -0,0 +1,47 @@
> [...]
> +        return '\n'.join([f"{key}={value}" for key, value in target.items()])
> +    try:
> +        print(dot_notate(json.loads(sys.stdin.read())))
> +    except json.JSONDecodeError as e:
> +        print(f'Error parsing JSON: {e}', file=sys.stderr)
> +  '';
> +
> +  attrToDot = x: builtins.readFile (runCommand "jsonToDot.dot" { } ''

Invite received! Do you think you can enable issues in your fork, to make it a bit easier to communicate?
