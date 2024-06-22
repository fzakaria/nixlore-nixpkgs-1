From: "freyacodes" <freyacodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 4.6.1 -> 4.8.0
Date: Sat, 22 Jun 2024 12:10:27 +0000
Message-ID: <321614.r2133793029@nixpkgs.nixlore.dev>
In-Reply-To: <321614@nixpkgs.nixlore.dev>
References: <321614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321614#pullrequestreview-2133793029
X-GitHub-Login: freyacodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ever since I started running this version, my config directory seems to be corrupted in such a way that darktable does not render images (except some thumbnails). This persisted with a downgrade to 4.6.1 (and a restore of library.db). This is both the case with and without OpenCL. This renders darktable unusable. 

I am unable to reproduce the issue with a fresh darktable config dir. Darktable seems to work fine under default configuration.

I am wondering if anyone else is experiencing such an issue? I will try to put together a proper bug report for the upstream once I have the time.
