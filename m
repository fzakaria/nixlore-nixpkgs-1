From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Mon, 15 Jan 2024 11:23:25 +0000
Message-ID: <279927.c1891979615@nixpkgs.nixlore.dev>
In-Reply-To: <279927@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#issuecomment-1891979615
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `cudatoolkit` should not be used anymore, as we now have split derivations that are more granular. The given CUDA capabilities are also not being taken into account here, and CUDA is still broken for Python as well.
> 
> I have fixed these things in #273665, but I haven't had the time to act on the feedback.

Ah thanks for the feedback, don't know how I completely missed that you had already basically already put in this PR! I'll have a look into putting in the fixes CUDA granularity for dlib/default.nix tonight. I've just been testing this on c++ dlib library so can't comment on the python stuff much unfortunately.
