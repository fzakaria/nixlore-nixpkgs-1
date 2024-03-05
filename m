From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.image_textlinedetector: fixed build
Date: Tue, 05 Mar 2024 21:37:22 +0000
Message-ID: <293082.r1918181125@nixpkgs.nixlore.dev>
In-Reply-To: <293082@nixpkgs.nixlore.dev>
References: <293082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293082#pullrequestreview-1918181125
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Something is weird, opencv is not present, even though it's a dep

While running examples:

```r
ins] r$> example(image_wordsegmentation)

img_wrr$> ## No test: 
img_wrr$> library(opencv)
Error in library(opencv) : there is no package called ‘opencv’

```
