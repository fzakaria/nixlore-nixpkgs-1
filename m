From: "dpolakovics" <dpolakovics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman and macvlan, can't reach pod
Date: Fri, 01 Dec 2023 17:44:18 +0000
Message-ID: <271453.c1836526552@nixpkgs.nixlore.dev>
In-Reply-To: <271453@nixpkgs.nixlore.dev>
References: <271453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271453#issuecomment-1836526552
X-GitHub-Login: dpolakovics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After digging around a bit i found why this is happening.
Macvlan doesn't allow to communicate with the host.

For everyone with the same problem:
https://stackoverflow.com/questions/49600665/docker-macvlan-network-inside-container-is-not-reaching-to-its-own-host#answer-64360858
