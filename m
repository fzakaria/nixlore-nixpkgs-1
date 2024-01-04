From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: 5.4.10 -> 6.0.0
Date: Thu, 04 Jan 2024 21:19:30 +0000
Message-ID: <277847.r1804987951@nixpkgs.nixlore.dev>
In-Reply-To: <277847@nixpkgs.nixlore.dev>
References: <277847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277847#pullrequestreview-1804987951
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've just tested `gnuplot_qt` with a few 2D and 3D graphs and everything works as expected.

I've also tested this new version via Julia's Gnuplot.jl package without any problem.

From the build log, I noticed that the `webp` terminal (new in 6.0), is currently not enabled due to missing dependencies, but this can be resolved in a separate PR later.

According to the [release notes](http://gnuplot.info/ReleaseNotes_6_0_0.html), backward compatibility is maintained and this upgrade should not cause big problems.

Reviewed-by: wentasah <wentasah@users.noreply.github.com>
