From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Mon, 14 Oct 2024 07:56:32 +0000
Message-ID: <347724.c2410347120@nixpkgs.nixlore.dev>
In-Reply-To: <347724@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#issuecomment-2410347120
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying the following example from the documentation:

```
.loadwfs http://webgis.regione.sardegna.it/geoserver/ows?service=WFS&request=GetFeature&typeName=dbu:ASL dbu:ASL asl_sardegna;
```

and it just hangs. Cancelling I get the following:

```
I/O warning : failed to load "http://webgis.regione.sardegna.it/geoserver/ows?service=WFS&request=GetFeature&typeName=dbu:ASL": No such file or directory
```

but it's the same from `master`, so I guess it really is down. I've tried with the other urls listed [here](https://www.gaia-gis.it/fossil/libspatialite/wiki?name=WFS), to list WFS data sources using `spatialite-gui` as well, no luck. They all seem to be down. I am not familiar at all with geospatial stuff, are there even any public http servers left at all?
