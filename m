From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Wed, 12 Feb 2025 11:02:15 +0000
Message-ID: <368739.c2653381075@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2653381075
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep that solved it, but i am curious on how exactly did you accurately find the package?

Step 1. Search the exact CVE identifier.
Step 2. Click a link that looks like the summary for that identifier. E.g. NVD page.
Step 3. Any remotely reasonable summary starts with the package name.
Step 4. Check how the name is transformed in Nixpkgs.
