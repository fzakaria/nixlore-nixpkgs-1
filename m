From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Thu, 01 Aug 2024 15:45:41 +0000
Message-ID: <326272.c2263393751@nixpkgs.nixlore.dev>
In-Reply-To: <326272@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#issuecomment-2263393751
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I think @gador was happy with the current state and at least I think I addressed everything @jtojnar mentioned. 

Yes. 

>     * The second commit uses the `name` attribute to (imho) improve the names of the generated store paths slightly.

I would advice against it. There is a PR from 2018 to generalize your idea (of including version attribute in the store name) (https://github.com/NixOS/nixpkgs/pull/49862) and even an RFC (https://github.com/NixOS/rfcs/pull/171) which has some pro and cons (e.g. https://github.com/NixOS/rfcs/pull/171#issuecomment-2082993487) but genereally I would like to see the package namining scheme unchanged for this PR.

This can be changed tree-wide if the RFC ever gets accepted.
