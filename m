From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-23.11 iteration 7 - 2024-04-04
Date: Wed, 10 Apr 2024 05:30:32 +0000
Message-ID: <301438.c2046566886@nixpkgs.nixlore.dev>
In-Reply-To: <301438@nixpkgs.nixlore.dev>
References: <301438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301438#issuecomment-2046566886
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `gdal` regressed a few tests on *-darwin (retried) and quite a few packages depend on it
  https://hydra.nixos.org/build/255521404/nixlog/4/tail
  https://hydra.nixos.org/build/255375799/nixlog/6/tail
  /cc e.g. maintainer @imincik
  ```
  FAILED gdrivers/wcs.py::test_wcs_1 - http.client.RemoteDisconnected: Remote end closed connection without response
  FAILED gdrivers/wcs.py::test_wcs_3 - AttributeError: module 'gdaltest' has no attribute 'wcs_ds'
  FAILED gdrivers/wcs.py::test_wcs_4 - AttributeError: module 'gdaltest' has no attribute 'wcs_ds'
  ```
