From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepfilternet: init at 0.5.6
Date: Wed, 31 Jan 2024 18:36:10 +0000
Message-ID: <276460.c1919706458@nixpkgs.nixlore.dev>
In-Reply-To: <276460@nixpkgs.nixlore.dev>
References: <276460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276460#issuecomment-1919706458
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a try. Rebasing on master to get easyeffects 7.1.3 and adding `deepfilternet-ladspa` to `buildInputs` & `ladspaPlugins` makes this work.

![image](https://github.com/NixOS/nixpkgs/assets/3314323/e2cd02ea-c977-4bd9-8e9d-76dd99d0c878)
