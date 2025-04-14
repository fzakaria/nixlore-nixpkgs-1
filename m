From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/firefox: support multiple packages
Date: Mon, 14 Apr 2025 16:06:00 +0000
Message-ID: <394456.c2802199559@nixpkgs.nixlore.dev>
In-Reply-To: <394456@nixpkgs.nixlore.dev>
References: <394456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394456#issuecomment-2802199559
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not do it like the `home-manager` module and add `programs.<arbitrary firefox derivative>`?
The module itself can just be generic and work for any firefox derivative.
