From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphhopper: init at 10.2
Date: Wed, 16 Apr 2025 14:17:04 +0000
Message-ID: <394116.c2809739134@nixpkgs.nixlore.dev>
In-Reply-To: <394116@nixpkgs.nixlore.dev>
References: <394116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394116#issuecomment-2809739134
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the review, I went ahead and added a basic test and update script.

Since the update script was fairly involved I elected for a nushell script instead of a regular bash script for better typing guarantees, however it was mainly put together by looking at other package's update scripts so do let me know if I am missing any idioms in regards to that.
