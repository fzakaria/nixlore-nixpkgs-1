From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ffmpeg-headless: uplift
Date: Fri, 22 Nov 2024 23:49:24 +0000
Message-ID: <354952.c2495109949@nixpkgs.nixlore.dev>
In-Reply-To: <354952@nixpkgs.nixlore.dev>
References: <354952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354952#issuecomment-2495109949
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No closure size worries from me. The only thing here that doesn’t seem like obviously a good idea is OpenMPT; Arch and Fedora don’t enable it and it’s unclear to me what their security track record is like. I’ll defer to your judgement on that one, but maybe we could wait and see if anyone really wants it? (I have to wonder how many people use Jellyfin to play tracker modules.)
