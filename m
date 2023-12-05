From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't depend on ffmpeg-full
Date: Tue, 05 Dec 2023 14:07:58 +0000
Message-ID: <271863.c1840862748@nixpkgs.nixlore.dev>
In-Reply-To: <271863@nixpkgs.nixlore.dev>
References: <271863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271863#issuecomment-1840862748
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyanmisaka thanks for the input.

Given that jellyfin appears to have put in a lot of work specifically to make heavy use of accelerated processing, I think a dependence on a fully-featured variant is justified. We'll either make an exception or introduce a jellyfin/hwaccel ffmpeg variant (jellyfin-ffmpeg uses a forked source anyways).

(You can unsubscribe from this thread now if you'd like, we'll ping you directly should further questions arise.)
