From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use passthru instead of // to expose rev and friends; fetchgit: support adding extra passthru values
Date: Fri, 03 Jan 2025 01:34:58 +0000
Message-ID: <370432.r2528466400@nixpkgs.nixlore.dev>
In-Reply-To: <370432@nixpkgs.nixlore.dev>
References: <370432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370432#pullrequestreview-2528466400
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like this direction, and I'd love to see the other fetchers brought into line. I have a few questions about order of application and expectations from these derivation factory functions. They're more curious than hard opinions.
