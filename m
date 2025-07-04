From: "jacobkoziej" <jacobkoziej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scopy: init at 2.0.0
Date: Fri, 04 Jul 2025 14:10:56 +0000
Message-ID: <421614.c3036429830@nixpkgs.nixlore.dev>
In-Reply-To: <421614@nixpkgs.nixlore.dev>
References: <421614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421614#issuecomment-3036429830
X-GitHub-Login: jacobkoziej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acid-bong

> The program is FOSS, why not build it from source?

**tldr:** I don't have the time right now.

I've considered it originally, but after seeing the [project's CI build script](https://github.com/analogdevicesinc/scopy/blob/v2.0.0/ci/ubuntu/ubuntu_build_process.sh) I decided against it since there's a few libraries that I'd need to package and most likely have to deal with the consequences of the massive diff between Scopy's fork of [gnuradio](https://github.com/gnuradio/gnuradio/compare/main...analogdevicesinc:gnuradio:scopy2-maint-3.10) if I decided against overriding its sources to use the fork. There's also this statement from appimageTools: https://github.com/NixOS/nixpkgs/blob/98453117858bb75819b800f3f52e23b1659e9bdf/doc/build-helpers/images/appimagetools.section.md?plain=1#L4

That said, I wouldn't mind turning this into a draft if the community isn't fine with this getting converted into a source build at a later time when I'm less busy :slightly_smiling_face:
