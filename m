From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Tue, 20 May 2025 02:29:11 +0000
Message-ID: <407910.c2892728276@nixpkgs.nixlore.dev>
In-Reply-To: <407910@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#issuecomment-2892728276
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mayavi-4.8.2  requires numpy_1, which conflicts with vtk that requires numpy_2, this will be fixed in mayavi-4.8.3.
