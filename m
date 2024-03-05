From: "yassineibr" <yassineibr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vagrant: 2.3.7 -> 2.4.1; adopt orphaned package
Date: Tue, 05 Mar 2024 09:02:18 +0000
Message-ID: <292672.c1978263735@nixpkgs.nixlore.dev>
In-Reply-To: <292672@nixpkgs.nixlore.dev>
References: <292672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292672#issuecomment-1978263735
X-GitHub-Login: yassineibr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I had a problem with the 2.3.7 of vagrant when trying to run the [metasploitable 3](https://github.com/rapid7/metasploitable3) vagrant file with windows machine, I get this error. 
![image](https://github.com/NixOS/nixpkgs/assets/75940849/7e2a9759-0526-4414-83e1-8095422190e7)
After some research I found that adding `openssl_legacy` to the `buildInputs` of Vagrant solved this error. I don't know if it is a good thing to add or not. But i just wanted to address this issue. 

NB: The screenshot was taken by running `vagrant up` using vagrant that is built with this PR.
