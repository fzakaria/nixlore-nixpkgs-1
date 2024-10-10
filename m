From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: heimdal
Date: Thu, 10 Oct 2024 15:25:01 +0000
Message-ID: <347616.c2405430861@nixpkgs.nixlore.dev>
In-Reply-To: <347616@nixpkgs.nixlore.dev>
References: <347616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347616#issuecomment-2405430861
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > lol
> 
> > Error: This request has been automatically failed because it uses a deprecated version of `actions/upload-artifact: v2`. Learn more: https://github.blog/changelog/2024-02-13-deprecation-notice-v1-and-v2-of-the-artifact-actions/

Ah alright, so they just need to update their CI so it can properly inform of success/failure.
