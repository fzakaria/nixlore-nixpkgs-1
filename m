From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: Downgrade textual to 0.82 temporarily
Date: Wed, 01 Jan 2025 14:54:25 +0000
Message-ID: <365766.c2567039099@nixpkgs.nixlore.dev>
In-Reply-To: <365766@nixpkgs.nixlore.dev>
References: <365766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365766#issuecomment-2567039099
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pcboy I actually updated `textual-textarea` as well and now `harlequin` doesn't crash when I type. This is my first time using this tool, but it seems fine from the little fiddling I did.

Here are the changes I did (GitHub didn't allow me to upload them as patch files for some reason):
[0001-harlequin-1.25.2-1.25.2-unstable-2024-12-30.txt](https://github.com/user-attachments/files/18285735/0001-harlequin-1.25.2-1.25.2-unstable-2024-12-30.txt)
[0002-textual-0.86.1-1.0.0.txt](https://github.com/user-attachments/files/18285736/0002-textual-0.86.1-1.0.0.txt)
[0003-textual-fastdatatable-0.10.0-0.11.0.txt](https://github.com/user-attachments/files/18285737/0003-textual-fastdatatable-0.10.0-0.11.0.txt)
[0004-textual-textarea-0.14.4-0.15.0.txt](https://github.com/user-attachments/files/18285738/0004-textual-textarea-0.14.4-0.15.0.txt)

In my opinion, updating `harlequin` to the latest commit is better than using an outdated dependency. We also don't need to wait for the next release if the unstable works.
