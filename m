From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgdboop: init at 1.3.1
Date: Tue, 17 Jun 2025 09:51:25 +0000
Message-ID: <405710.c2979705796@nixpkgs.nixlore.dev>
In-Reply-To: <405710@nixpkgs.nixlore.dev>
References: <405710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405710#issuecomment-2979705796
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> has a high chance to disappear in the future due to unstable or unreliable URLs

Because most projects require PRs to use force pushing to apply suggested changes, the previous commit hash will lose its reference and will eventually be garbage collected. When the GC happens is a feature of the GitHub database itself. Therefore we must extract and apply patch file. `pull/<number>.patch` is even easier to change, so it's also strictly prohibited.
