From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq crash when copying blocks
Date: Sun, 21 Jan 2024 17:06:37 +0000
Message-ID: <282430.c1902697619@nixpkgs.nixlore.dev>
In-Reply-To: <282430@nixpkgs.nixlore.dev>
References: <282430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282430#issuecomment-1902697619
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested with our electron_27-bin (27.0.0) and can't reproduce the issue.
> So the issue seem to be in (our) electron 27.2.2.

I would not make this assumption (that the version is the difference). For electron vs. electron-bin, there might also be differences in the GIO_EXTRA_MODULES and other environment variables set in the wrapper, and how it interacts with other dependencies/components.
