From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao-bin: init at 2.2.1
Date: Fri, 18 Apr 2025 12:00:27 +0000
Message-ID: <398935.c2815318038@nixpkgs.nixlore.dev>
In-Reply-To: <398935@nixpkgs.nixlore.dev>
References: <398935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398935#issuecomment-2815318038
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't we compile the web ui into the source build binary?

Hi,

Yes, I've already tried to build the UI from the sources.
This is no easy task, and I'm not sufficiently familiar with Yarn management on Nix for that.
Currently, I'm on the stable version 2.2.0 of OpenBao, which requires Go 1.24, which is only available in 25.05.
Adding the binary in this specific case allows both compatibility with 24.11 and UI support.

Best Regards
