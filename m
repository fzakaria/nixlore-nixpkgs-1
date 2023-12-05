From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch most users from abandoned `libelf` to `elfutils`
Date: Tue, 05 Dec 2023 19:41:59 +0000
Message-ID: <271473.c1841503589@nixpkgs.nixlore.dev>
In-Reply-To: <271473@nixpkgs.nixlore.dev>
References: <271473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271473#issuecomment-1841503589
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> propagatedNativeBuildInputs

I would think if it's also a runtime dependency (as buildInputs suggests that it is?) that it ought to go into `propagatedBuildInputs`? 

I use this [gist](https://gist.github.com/CMCDragonkai/45359ee894bc0c7f90d562c4841117b5) to understand this business. But I definitely don't have it on lockdown.
