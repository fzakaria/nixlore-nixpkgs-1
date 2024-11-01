From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.gradio: add relaxed aiofiles and markupsafe deps
Date: Fri, 01 Nov 2024 12:53:00 +0000
Message-ID: <352853.c2451825051@nixpkgs.nixlore.dev>
In-Reply-To: <352853@nixpkgs.nixlore.dev>
References: <352853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352853#issuecomment-2451825051
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were pinned in https://github.com/gradio-app/gradio/pull/4885 to prevent gradio apps from breaking.
Relaxing the deps reintroduces this issue. I suppose that is better than keeping a broken build, but making the correct major versions available would arguably be the better solution.
