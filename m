From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working
Date: Tue, 12 Nov 2024 02:12:32 +0000
Message-ID: <353882.c2469450168@nixpkgs.nixlore.dev>
In-Reply-To: <353882@nixpkgs.nixlore.dev>
References: <353882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353882#issuecomment-2469450168
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good find. The linked bug as the rationale for marking it unsupported (https://github.com/lexiforest/curl_cffi/issues/394) seems problematic enough that reverting the curl-cffi update probably makes sense.
