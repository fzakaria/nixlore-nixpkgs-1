From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] louvre: init at 1.1.0-1
Date: Wed, 20 Dec 2023 11:53:51 +0000
Message-ID: <269247.c1864346484@nixpkgs.nixlore.dev>
In-Reply-To: <269247@nixpkgs.nixlore.dev>
References: <269247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269247#issuecomment-1864346484
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be missing something but I don't see a binary:
./result-dev/
├── include
│   └── Louvre
│       ├── LAnimation.h
│       ├── LBaseSurfaceRole.h
│       ├── LClient.h
│       ├── LCompositor.h
│       ├── LCursor.h
│       ├── LCursorRole.h
│       ├── LDataDevice.h
│       ├── LDataOffer.h
│       ├── LDataSource.h
│       ├── LDNDIconRole.h
│       ├── LDNDManager.h
│       ├── LFramebuffer.h
│       ├── LKeyboard.h
│       ├── LLauncher.h
│       ├── LLayerView.h
│       ├── LLog.h
│       ├── LNamespaces.h
│       ├── LObject.h
│       ├── LOpenGL.h
│       ├── LOutputFramebuffer.h
│       ├── LOutput.h
│       ├── LOutputMode.h
│       ├── LPainter.h
│       ├── LPointer.h
│       ├── LPoint.h
│       ├── LPopupRole.h
│       ├── LPositioner.h
│       ├── LRect.h
│       ├── LRegion.h
│       ├── LRenderBuffer.h
│       ├── LResource.h
│       ├── LScene.h
│       ├── LSceneView.h
│       ├── LSeat.h
│       ├── LSize.h
│       ├── LSolidColorView.h
│       ├── LSubsurfaceRole.h
│       ├── LSurface.h
│       ├── LSurfaceView.h
│       ├── LTexture.h
│       ├── LTextureView.h
│       ├── LTime.h
│       ├── LTimer.h
│       ├── LToplevelRole.h
│       ├── LView.h
│       ├── LXCursor.h
│       ├── other
│       │   ├── cursor.h
│       │   ├── stb_image.h
│       │   └── stb_image_write.h
│       ├── private
│       │   ├── LAnimationPrivate.h
│       │   ├── LBaseSurfaceRolePrivate.h
│       │   ├── LClientPrivate.h
│       │   ├── LCompositorPrivate.h
│       │   ├── LCursorPrivate.h
│       │   ├── LCursorRolePrivate.h
│       │   ├── LDataDevicePrivate.h
│       │   ├── LDataOfferPrivate.h
│       │   ├── LDataSourcePrivate.h
│       │   ├── LDNDIconRolePrivate.h
│       │   ├── LDNDManagerPrivate.h
│       │   ├── LKeyboardPrivate.h
│       │   ├── LLayerViewPrivate.h
│       │   ├── LObjectPrivate.h
│       │   ├── LOutputFramebufferPrivate.h
│       │   ├── LOutputModePrivate.h
│       │   ├── LOutputPrivate.h
│       │   ├── LPainterPrivate.h
│       │   ├── LPointerPrivate.h
│       │   ├── LPopupRolePrivate.h
│       │   ├── LPositionerPrivate.h
│       │   ├── LRenderBufferPrivate.h
│       │   ├── LResourcePrivate.h
│       │   ├── LScenePrivate.h
│       │   ├── LSceneViewPrivate.h
│       │   ├── LSeatPrivate.h
│       │   ├── LSolidColorViewPrivate.h
│       │   ├── LSubsurfaceRolePrivate.h
│       │   ├── LSurfacePrivate.h
│       │   ├── LSurfaceViewPrivate.h
│       │   ├── LTexturePrivate.h
│       │   ├── LTextureViewPrivate.h
│       │   ├── LTimerPrivate.h
│       │   ├── LToplevelRolePrivate.h
│       │   ├── LViewPrivate.h
│       │   └── LXCursorPrivate.h
│       └── protocols
│           ├── LinuxDMABuf
│           │   ├── GLinuxDMABuf.h
│           │   ├── LDMABuffer.h
│           │   ├── linux-dmabuf-unstable-v1.h
│           │   ├── private
│           │   │   ├── GLinuxDMABufPrivate.h
│           │   │   ├── LDMABufferPrivate.h
│           │   │   ├── RLinuxBufferParamsPrivate.h
│           │   │   └── RLinuxDMABufFeedbackPrivate.h
│           │   ├── RLinuxBufferParams.h
│           │   └── RLinuxDMABufFeedback.h
│           ├── Wayland
│           │   ├── GCompositor.h
│           │   ├── GDataDeviceManager.h
│           │   ├── GOutput.h
│           │   ├── GSeat.h
│           │   ├── GSubcompositor.h
│           │   ├── private
│           │   │   ├── GCompositorPrivate.h
│           │   │   ├── GDataDeviceManagerPrivate.h
│           │   │   ├── GOutputPrivate.h
│           │   │   ├── GSeatPrivate.h
│           │   │   ├── GSubcompositorPrivate.h
│           │   │   ├── RCallbackPrivate.h
│           │   │   ├── RDataDevicePrivate.h
│           │   │   ├── RDataOfferPrivate.h
│           │   │   ├── RDataSourcePrivate.h
│           │   │   ├── RKeyboardPrivate.h
│           │   │   ├── RPointerPrivate.h
│           │   │   ├── RRegionPrivate.h
│           │   │   ├── RSubsurfacePrivate.h
│           │   │   └── RSurfacePrivate.h
│           │   ├── RCallback.h
│           │   ├── RDataDevice.h
│           │   ├── RDataOffer.h
│           │   ├── RDataSource.h
│           │   ├── RKeyboard.h
│           │   ├── RPointer.h
│           │   ├── RRegion.h
│           │   ├── RSubsurface.h
│           │   ├── RSurface.h
│           │   └── wayland.h
│           ├── WpPresentationTime
│           │   ├── GWpPresentation.h
│           │   ├── presentation-time.h
│           │   ├── private
│           │   │   ├── GWpPresentationPrivate.h
│           │   │   └── RWpPresentationFeedbackPrivate.h
│           │   └── RWpPresentationFeedback.h
│           ├── XdgDecoration
│           │   ├── GXdgDecorationManager.h
│           │   ├── private
│           │   │   ├── GXdgDecorationManagerPrivate.h
│           │   │   └── RXdgToplevelDecorationPrivate.h
│           │   ├── RXdgToplevelDecoration.h
│           │   └── xdg-decoration-unstable-v1.h
│           └── XdgShell
│               ├── GXdgWmBase.h
│               ├── private
│               │   ├── GXdgWmBasePrivate.h
│               │   ├── RXdgPopupPrivate.h
│               │   ├── RXdgPositionerPrivate.h
│               │   ├── RXdgSurfacePrivate.h
│               │   └── RXdgToplevelPrivate.h
│               ├── RXdgPopup.h
│               ├── RXdgPositioner.h
│               ├── RXdgSurface.h
│               ├── RXdgToplevel.h
│               └── xdg-shell.h
├── lib
│   └── pkgconfig
│       └── Louvre.pc
└── nix-support
    └── propagated-build-inputs

19 directories, 146 files
