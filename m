From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix run0 failing to run commands
Date: Tue, 15 Jul 2025 20:24:54 +0000
Message-ID: <419588.r3022181586@nixpkgs.nixlore.dev>
In-Reply-To: <419588@nixpkgs.nixlore.dev>
References: <419588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419588#pullrequestreview-3022181586
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree with @ElvishJerricco that we don't need new options to toggle the PAM service. The PAM service itself doesn't provide added security it's just a configuration how the application using it is authenticating users.

Since I've been looking at the issue in the past and looking into some of the modules that the upstream unit adds, I would say let's merge this PR as-is for now. I'm also not happy with some of the stuff in our PAM module but simply adding the PAM service does fix run0.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
