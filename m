From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: extras;google;auto not found
Date: Tue, 14 Jan 2025 21:36:14 +0000
Message-ID: <373785.c2591153554@nixpkgs.nixlore.dev>
In-Reply-To: <373785@nixpkgs.nixlore.dev>
References: <373785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373785#issuecomment-2591153554
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@daniel-naegele Thank you for your contribution. The problem is that `extras;google;auto` is not available in the [android-automative's XML](https://dl.google.com/android/repository/sys-img/android-automotive/sys-img2-3.xml), or any other Google's XML files we fetch in the `androidenv`. By any chance, do you have a link to the XML that contains this path?
