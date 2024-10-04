From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: cache dir is not cleared upon version upgrade
Date: Fri, 04 Oct 2024 20:47:56 +0000
Message-ID: <346016.c2394548453@nixpkgs.nixlore.dev>
In-Reply-To: <346016@nixpkgs.nixlore.dev>
References: <346016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346016#issuecomment-2394548453
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the cache expensive to populate? Why not wipe it every time the service is about to start, with ExecStartPre=?
