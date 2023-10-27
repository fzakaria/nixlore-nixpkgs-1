From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: complement buildInputs
Date: Fri, 27 Oct 2023 22:10:21 +0000
Message-ID: <261742.c1783563779@nixpkgs.nixlore.dev>
In-Reply-To: <261742@nixpkgs.nixlore.dev>
References: <261742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261742#issuecomment-1783563779
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I absolutely support it. I have noticed that you had done a lot of work after this PR. Is it already solved?

Yes, it is solved. But I am going to make another PR for a separate output for the sddm theme.

> I noticed that you used `propagatedUserEnvPkgs` instead of `buildInputs` in https://github.com/NixOS/nixpkgs/pull/262552/files#diff-cbca472085afa11e13fe20c7ecd21fd62798afa6f1e11a44f34636150b0a9fc4R85 . But I have trouble to understand and could found little description about `propagatedUserEnvPkgs`, could you please explain it to me if you have time, I would appriciate it with honor.

In fact it is not well documented. I think because there is an attempt to deprecate it. See https://github.com/NixOS/nixpkgs/issues/43049.

It includes the listed packages in the environment. For binaries it is usually better to build wrappers that indicates where the dependencies can be found. But for other cases, like themes, that does not work.

Later on if I find a good explanation I tell you.
