From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mocket: disable test_httprettish_httpx_session on darwin
Date: Tue, 22 Apr 2025 18:06:36 +0000
Message-ID: <400644.c2822093397@nixpkgs.nixlore.dev>
In-Reply-To: <400644@nixpkgs.nixlore.dev>
References: <400644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400644#issuecomment-2822093397
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mayersj1 I spent maybe 20 minutes looking for an upstream issue and trying to see if there was an obvious reason why it was failing, but didn't find anything conclusive. figured unbreaking all dependent packages was worth just disabling the test, but happy to do something different if you're able to find a way to fix the actual test -- would definitely be preferable.
