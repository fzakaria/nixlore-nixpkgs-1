From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Sat, 19 Apr 2025 12:36:52 +0000
Message-ID: <399610.c2816691374@nixpkgs.nixlore.dev>
In-Reply-To: <399610@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#issuecomment-2816691374
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't even know about this. Thank your packaging this. 

During testing, I couldn't download books:

`(z-library:34490): GLib-GIO-ERROR **: 14:32:44.522: Settings schema 'org.gtk.Settings.FileChooser' is not installed`

The FileChooser is definitely available, so I assume this is somehow due to the testing environment, but I thought I'd mention it, as I don't remember having that issue with other graphical applications in nixpkgs-review.
