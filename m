From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pitivi, python311Packages.librosa
Date: Wed, 01 May 2024 01:29:54 +0000
Message-ID: <306859.c2087835819@nixpkgs.nixlore.dev>
In-Reply-To: <306859@nixpkgs.nixlore.dev>
References: <306859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306859#issuecomment-2087835819
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found two reports of this upstream:

https://github.com/librosa/librosa/issues/1834
https://github.com/librosa/librosa/issues/1830

It's supposed to be fixed in `0.10.2`; https://github.com/librosa/librosa/pull/1832 looks like it tracks release of that version.
