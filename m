From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Wed, 16 Oct 2024 07:09:03 +0000
Message-ID: <348417.c2415913907@nixpkgs.nixlore.dev>
In-Reply-To: <348417@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#issuecomment-2415913907
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what is the best course of action here, this PR is likely fine but we're broken by a dependency that is broken on master.

![image](https://github.com/user-attachments/assets/4e4ec5ba-b474-421a-8d35-cc088b12df85)

from the upstream tags page, it seems like the switch from pyqt5 to pyqt6 happened at 0.0.16. Perhaps for the time being we could bump it form 0.0.12 to 0.0.15? [Assuming pyqt5 isn't broken]. 

Actually now that I think about it, from that specific [commit](https://github.com/johnfanv2/LenovoLegionLinux/commit/ce76e3b6f04fabc670da69ca2ca618769b55de8f) it looks like changing from pyqt5 to pyqt6 didn't involve any changes to the code base. So I suppose we could try building 0.0.18 with pyqt5 instead?
