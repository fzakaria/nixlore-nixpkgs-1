From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working (again?)
Date: Thu, 17 Jul 2025 04:01:47 +0000
Message-ID: <402179.c3082398919@nixpkgs.nixlore.dev>
In-Reply-To: <402179@nixpkgs.nixlore.dev>
References: <402179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402179#issuecomment-3082398919
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgarvin: I just checked again to make sure...

Both `./yt-dlp_linux -v` and `./yt-dlp_linux --list-impersonate-targets` give the expected outputs. But did you try a download that requires curl-cffi?

I'm getting a `SSL: CERTIFICATE_VERIFY_FAILED` error, and the most likely reason is that `yt-dlp_linux` didn't bundle any TLS certificates...
