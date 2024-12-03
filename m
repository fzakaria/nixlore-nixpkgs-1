From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: init at 0.3.0
Date: Tue, 03 Dec 2024 21:43:31 +0000
Message-ID: <357976.c2515610766@nixpkgs.nixlore.dev>
In-Reply-To: <357976@nixpkgs.nixlore.dev>
References: <357976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357976#issuecomment-2515610766
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I just got the same error after building with the patch, after adding the `gst_all_1.gst-plugin-good` and the ` gst_all_1.gst-plugin-bad` it works with all the audio samples.
> 
> Wait, does this mean you were able to open the app? Didn't you say it showed a blank screen?
> 
> (By the way, it opens for me without problems.)

At first when I tried launching the app after building all I got was blank screen and  nothing more, after rebuilding a few more time with the `gst_all_1.gst-plugins-good` and `gst_all_1.gst-plugins-bad` it launched successfully and the audio samples worked too.
