From: "kmogged" <kmogged@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buckets: init at 0.71.1
Date: Fri, 12 Jan 2024 18:43:33 +0000
Message-ID: <278182.c1889784625@nixpkgs.nixlore.dev>
In-Reply-To: <278182@nixpkgs.nixlore.dev>
References: <278182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278182#issuecomment-1889784625
X-GitHub-Login: kmogged
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp When I attempted running the nixpkg of buckets on fresh install of Manjaro Gnome I noticed that the fontconfig and this version were not compatible. It's attempting to use the installed version of fontconfig on Manjaro. I'm able to run the AppImage downloaded from the site with no issues, so that could be a workaround if you need the application today (chmod +x *.AppImage).

I also attempted to package up the debian version, but that introduces a lot of complexities. This is a proprietary app with no source code available, but it's an Electron app. I might be able to get this working with some time. Wrapping the AppImage is the quickest method on NixOS. I have been using the latest version, but I'm not satisfied with how I have to start the application twice to get it running.
