From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop-source: init at 7.46.0
Date: Fri, 21 Mar 2025 16:18:48 +0000
Message-ID: <388586.c2743848082@nixpkgs.nixlore.dev>
In-Reply-To: <388586@nixpkgs.nixlore.dev>
References: <388586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388586#issuecomment-2743848082
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you the sole author of this code?

Yes

I'm potentially open to re-licensing the code as MIT for usage in Nixpkgs, but I have to note that the update process is less than ideal in my package, since it requires regenerating the ringrtc dependencies file.
I would be concerned about the package eventually ending up outdated and unmaintained.
