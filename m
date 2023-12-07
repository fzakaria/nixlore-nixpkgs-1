From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox no WebGL and no audio (both firefox-esr and firefox)
Date: Thu, 07 Dec 2023 08:47:13 +0000
Message-ID: <272269.c1844919982@nixpkgs.nixlore.dev>
In-Reply-To: <272269@nixpkgs.nixlore.dev>
References: <272269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272269#issuecomment-1844919982
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the problem here is that I use nix for reproducible development environments and builds. Part of my build scenario consists in launching a firefox browser and testing some stuff via selenium. So far, this has worked like a charm, and I really like the reproducibility. Not supporting WebGL is however a big deal, because some of the test scenarios need a WebGL-enabled browser.

I try to circumvent the problem using nixGL, but fixing this issue would make things a lot easier.
