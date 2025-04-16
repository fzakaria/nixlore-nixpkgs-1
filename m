From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.ansible
Date: Wed, 16 Apr 2025 06:47:30 +0000
Message-ID: <390977.c2808560147@nixpkgs.nixlore.dev>
In-Reply-To: <390977@nixpkgs.nixlore.dev>
References: <390977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390977#issuecomment-2808560147
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because unstable is still on Ansible 2.17 which supports only Python 3.12.
Ansible 2.18 would support Python 3.13

https://docs.ansible.com/ansible/latest/reference_appendices/release_and_maintenance.html#support-life

Nevermind it is on version 2.18, I should look more at the code and not the search.
