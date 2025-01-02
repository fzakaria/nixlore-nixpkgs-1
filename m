From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: Downgrade textual to 0.82 temporarily
Date: Thu, 02 Jan 2025 02:10:33 +0000
Message-ID: <365766.c2567227236@nixpkgs.nixlore.dev>
In-Reply-To: <365766@nixpkgs.nixlore.dev>
References: <365766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365766#issuecomment-2567227236
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @eljamm . I confirm it works with your changes. :+1: 

I'm fine with bumping to latest commit indeed if it works. My only worry here is we are also bumping textual itself and I think there are quite a few packages using it. Let's see how it goes. I will first open a separate PR for textual and textual-fastdatatable + textarea.
