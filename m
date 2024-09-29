From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats.xml: init
Date: Sun, 29 Sep 2024 21:43:28 +0000
Message-ID: <342633.rc1780185799@nixpkgs.nixlore.dev>
In-Reply-To: <342633.rc1765563140@nixpkgs.nixlore.dev>
References: <342633@nixpkgs.nixlore.dev> <342633.rc1765563140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342633#discussion_r1780185799
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
> @@ -469,4 +469,29 @@ in runBuildTests {
> [...]
> +      <root class="example" id="123">
> +        <child1 name="child1Name">text node</child1>
> +        <child2>
> +          <grandchild>This is a grandchild text node.</grandchild>
> +        </child2>
> +      </root>
> +    '';
> +  };

since this will not be the "perfect/best" xml-exporter for nix, I would suggest to get started, but name it "specially" (not `xml` as we both agreed above.).

Surely there are a lot of things to improve, but in the end we should enable other users to enable new NixOS-options. Migrating this to other formats seems tedious (manual work), but doable.

Documentation is currently missing completely, because I do not know where to put it. Any suggestions where to put it?
