From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature requiement: `pkg-config` support of `hdf5` series packages needed
Date: Fri, 17 Nov 2023 15:52:37 +0000
Message-ID: <268125.c1816673314@nixpkgs.nixlore.dev>
In-Reply-To: <268125@nixpkgs.nixlore.dev>
References: <268125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268125#issuecomment-1816673314
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you put `hdf5` in your `buildInputs` you will automatically have the `dev`  output of `hdf5` in your environment.
