From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: split dev output
Date: Sat, 12 Dec 2026 04:44:39 +0000
Message-ID: <568868.c7644662232@nixpkgs.nixlore.dev>
In-Reply-To: <568868@nixpkgs.nixlore.dev>
References: <568868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568868#issuecomment-7644662232
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wentasah Thx for looking. I don't think the failures are coming from this change. The itk and gdcm packages are already failing with the same errors on master, and everything else is downtree of those. Might be the recent swig bump? Can look, but I don't think it should block this change.
