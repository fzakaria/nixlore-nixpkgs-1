From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox cannot play flac files
Date: Wed, 03 Apr 2024 16:49:56 +0000
Message-ID: <299530.c2035101702@nixpkgs.nixlore.dev>
In-Reply-To: <299530@nixpkgs.nixlore.dev>
References: <299530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299530#issuecomment-2035101702
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this recent arch forum thread https://bbs.archlinux.org/viewtopic.php?id=294243
Says that setting `media.rdd-process.enabled` to true fixes it. Fixed it for me too.
