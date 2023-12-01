From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.98.0 -> 4.99.0
Date: Fri, 01 Dec 2023 08:09:39 +0000
Message-ID: <268489.c1835653312@nixpkgs.nixlore.dev>
In-Reply-To: <268489@nixpkgs.nixlore.dev>
References: <268489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268489#issuecomment-1835653312
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> While at it dropped local patch as upstream does not retain hostname and build user by default.
>
> Would you mind splitting that out into a separate commit?

I assumed it was only possible to remove the patch after the update? If it can be removed before, then I agree with splitting the commit.
