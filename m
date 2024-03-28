From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs/kde-pim: init
Date: Thu, 28 Mar 2024 15:31:59 +0000
Message-ID: <299599.c2025507920@nixpkgs.nixlore.dev>
In-Reply-To: <299599@nixpkgs.nixlore.dev>
References: <299599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299599#issuecomment-2025507920
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to clarify the open question about how to install Kontact, Merkuro and standalone KMail etc: 

Currently, it is planned to have them listed normally, and not activated by the service proposed here?

I think that would be a deviation from how things work in NixOS today.
What are the reasons for this?

I would rather choose between them as options of the service, as used to in other cases.
