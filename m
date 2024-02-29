From: "rockowitz" <rockowitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.ddcutil` should set up a working `ddcutil`
Date: Thu, 29 Feb 2024 19:46:23 +0000
Message-ID: <292049.c1971842915@nixpkgs.nixlore.dev>
In-Reply-To: <292049@nixpkgs.nixlore.dev>
References: <292049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292049#issuecomment-1971842915
X-GitHub-Login: rockowitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that as of ddcutil 2.0, installation generally takes care of ensuring that driver i2c-dev is loaded and that the logged on uses has read/write access to /dev/i2c devices associated with displays.  See the [release notes for version 2.0.0](http://www.ddcutil.com/release_notes/).
