From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: add java bindings
Date: Mon, 15 Jan 2024 09:10:16 +0000
Message-ID: <280279.c1891634322@nixpkgs.nixlore.dev>
In-Reply-To: <280279@nixpkgs.nixlore.dev>
References: <280279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280279#issuecomment-1891634322
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GDAL teams defaults to building it Java (if `ant` & `jdk` are available) and we already have a `withX` approach for other optional features so I tend to go with `withJava` to keep things consistent.

That being said, I'm not the maintainer.
