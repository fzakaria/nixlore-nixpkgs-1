From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [bevy-cli, bevy]: init at 0-unstable-cli-v0.1.0-alpha.1
Date: Fri, 18 Jul 2025 23:31:34 +0000
Message-ID: <411755.c3091249241@nixpkgs.nixlore.dev>
In-Reply-To: <411755@nixpkgs.nixlore.dev>
References: <411755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411755#issuecomment-3091249241
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> - version = "0-unstable-${version_tag}";
> + version = "0.1.0-alpha.1";
> ```
> 
> ```diff
> - tag = version_tag;
> + tag = "cli-v${version}";
> ```

Are you kidding me? We already agreed that this is incorrect. You can't be serious. The repository has [four tags](https://github.com/TheBevyFlock/bevy_cli/tags), and each one has a different name. What you want here is simply not plausible.
