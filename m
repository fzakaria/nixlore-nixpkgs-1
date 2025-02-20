From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: home-assistant (caused by uv upgrade 0.6.1 -> 0.6.2)
Date: Thu, 20 Feb 2025 23:54:12 +0000
Message-ID: <383777.c2672974647@nixpkgs.nixlore.dev>
In-Reply-To: <383777@nixpkgs.nixlore.dev>
References: <383777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383777#issuecomment-2672974647
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you see a build failure post a log of the failing build. I cannot reproduce any build failure on master right now.

```
HEAD is now at f9b81f4f84a7 rosa: 1.2.49 -> 1.2.50 (#383758)
$ nix build .#home-assistant --print-out-paths
/nix/store/bhhlz35snfnj511sjfdhaqdnzyvm3107-homeassistant-2025.2.4
