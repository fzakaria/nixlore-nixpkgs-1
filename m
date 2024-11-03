From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add librist
Date: Sun, 03 Nov 2024 23:16:43 +0000
Message-ID: <353473.c2453614677@nixpkgs.nixlore.dev>
In-Reply-To: <353473@nixpkgs.nixlore.dev>
References: <353473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353473#issuecomment-2453614677
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure why nixpkgs-review isn't working for you but you shouldn't attempt to run it anyways because ffmpeg will cause thousands of package rebuilds that will take multiple days to perform on even a quite fast machine. It's enough if you can show that all versions of ffmpeg build and that the thing you intended to change works as it should.

Speaking of which, could you summarise for us what RIST is useful for and how we could test that it works as expected?

I'd also like to know whether this fits the criteria for being in the headless variant; is this something you'd customarily expect a distro's ffmpeg to ship or is this a niche thing that ffmpeg technically supports but barely anyone needs?
