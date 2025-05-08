From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Thu, 08 May 2025 12:59:57 +0000
Message-ID: <404663.c2862967077@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-2862967077
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a "software regression". Removing the label.

> but they really shouldn't be using it

I am not aware of any plug and play bootable solutions like Ventoy that would make me migrate from Ventoy, I am afraid. 

> * `meta.license = lib.licenses.unfree` to at band-aid inherited licensing issues

Agreed, PRs are welcomed. 

> * Removal

That's a bit too "extreme", and preemptive removals are not necessarily entertained on Nixpkgs. Unless serious CVEs and copyright issues pop up, I would be satisfied with a just unfree license marking, and probably a meta.insecure warning. 

We ourselves on Nixpkgs, don't even build it from source, so we should probably fix that first before talking about a blobless setup. Again PRs are welcomed for that front.

As a discussion is going on upstream (https://github.com/ventoy/Ventoy/issues/3224), I would recommend waiting (at least a week) and see how it plays out.
