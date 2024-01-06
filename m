From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] openexr 3
Date: Sat, 06 Jan 2024 23:52:10 +0000
Message-ID: <279061.c1879881497@nixpkgs.nixlore.dev>
In-Reply-To: <279061@nixpkgs.nixlore.dev>
References: <279061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279061#issuecomment-1879881497
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a strong opinion here, but it just seems like a smart move. Less packages to maintain, less breakages to fix (openexr has been broken on musl a dozend times), probably a smaller closure size.

Since none of the other big distros are using it, it is going to slowly rot away and it will fall back to us to fix all these build issues once they arise.

https://github.com/void-linux/void-packages/pull/39852
