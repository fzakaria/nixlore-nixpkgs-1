From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Videos don't play - hardware video decoding using libva fails on nvidia
Date: Sat, 26 Apr 2025 15:08:09 +0000
Message-ID: <401985.c2832306146@nixpkgs.nixlore.dev>
In-Reply-To: <401985@nixpkgs.nixlore.dev>
References: <401985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401985#issuecomment-2832306146
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The requested logs
```
[RDD 37216: Main Thread]: D/PlatformDecoderModule PDMInitializer, Init PDMs in RDD process
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFMPEG: version: 0x100, macro: 61, micro: 101, isFFMpeg: yes
[RDD 37216: Main Thread]: D/PlatformDecoderModule Support AV_CODEC_ID_H264 for hw decoding
[RDD 37216: Main Thread]: D/PlatformDecoderModule Support AV_CODEC_ID_HEVC for hw decoding
[RDD 37216: Main Thread]: D/PlatformDecoderModule Support AV_CODEC_ID_VP8 for hw decoding
[RDD 37216: Main Thread]: D/PlatformDecoderModule Support AV_CODEC_ID_VP9 for hw decoding
[RDD 37216: Main Thread]: D/PlatformDecoderModule Support AV_CODEC_ID_AV1 for hw decoding
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFMPEG: version: 0x100, macro: 61, micro: 100, isFFMpeg: yes
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFVPX: Link result: Success
[RDD 37216: Main Thread]: D/PlatformDecoderModule Support AV_CODEC_ID_VP8 for hw decoding
[RDD 37216: Main Thread]: D/PlatformDecoderModule Support AV_CODEC_ID_VP9 for hw decoding
[RDD 37216: Main Thread]: D/PlatformDecoderModule Support AV_CODEC_ID_AV1 for hw decoding
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder rejects requested type 'video/avc'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/avc'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/avc'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/vp9'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/vp9'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/vp8'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/vp8'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/av1'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/av1'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder rejects requested type 'video/hevc'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/hevc'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/hevc'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder rejects requested type 'audio/mp4a-latm'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mp4a-latm'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mp4a-latm'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mpeg'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mpeg'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/opus'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/opus'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/vorbis'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/vorbis'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/flac'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/flac'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/x-wav'
[RDD 37216: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/x-wav'
[Parent 37104: Main Thread]: D/PlatformDecoderModule Broadcast support from 'RDD', support=H264 SW HW
VP9 SW HW
VP8 SW HW
AV1 SW HW
HEVC SW HW
AAC SW
MP3 SW
Opus SW
Vorbis SW
FLAC SW
Wave SW
[Child 37261: MediaSupervisor #1]: D/PlatformDecoderModule PDMInitializer, Init PDMs in Content process
[Child 37261: MediaSupervisor #1]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/vorbis
[Child 37261: MediaSupervisor #1]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/vorbis
[Child 37261: MediaSupervisor #1]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/vorbis
[Child 37261: MediaSupervisor #1]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/vorbis
[Child 37261: MediaSupervisor #1]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/vorbis
[Utility 37485: Main Thread]: D/PlatformDecoderModule PDMInitializer, Init PDMs in Utility process
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFMPEG: version: 0x100, macro: 61, micro: 100, isFFMpeg: yes
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFVPX: Link result: Success
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFMPEG: version: 0x100, macro: 61, micro: 101, isFFMpeg: yes
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder rejects requested type 'video/avc'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/avc'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/avc'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/vp9'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/vp9'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/vp8'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/vp8'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/av1'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/av1'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder rejects requested type 'video/hevc'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/hevc'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/hevc'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder rejects requested type 'audio/mp4a-latm'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mp4a-latm'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mp4a-latm'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mpeg'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mpeg'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/opus'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/opus'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/vorbis'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/vorbis'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/flac'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/flac'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/x-wav'
[Utility 37485: Main Thread]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/x-wav'
[Parent 37104: Main Thread]: D/PlatformDecoderModule Broadcast support from 'Utility Generic', support=H264 SW
VP9 SW
VP8 SW
AV1 SW
HEVC SW
AAC SW
MP3 SW
Opus SW
Vorbis SW
FLAC SW
Wave SW
[Utility 37485: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/vorbis'
[Utility 37485: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/vorbis'
[Child 37261: RemVidChild]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f4a09614820] ::RemoteMediaDataDecoder: 7f4a09614820 is created
[Child 37261: RemVidChild]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f4a09614820] ::operator(): 7f4a09614820 RemoteDecoderChild has been initialized - description: ffvpx audio decoder (Utility Generic remote), process: utility+audioDecoder_Generic, codec: vorbis
[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::Decode: AudioTrimmer::Decode
[Child 37261: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::PrepareTrimmers: sample[{0,44100},{0,44100}] no trimming information
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=0µs ; mTime=0µs ; mTimecode=0µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=0µs ; mTime=0µs ; mTimecode=0µs
[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37261: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::HandleDecodedResult: decoded buffer [{0,1000000}, {0,1000000}] doesn't need trimming
[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::Decode: AudioTrimmer::Decode
[Child 37261: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::PrepareTrimmers: sample[{0,44100},{128,44100}] no trimming information
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=2902µs ; mTime=0µs ; mTimecode=2902µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=2902µs ; mTime=0µs ; mTimecode=2902µs
[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37261: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::HandleDecodedResult: decoded buffer [{0,44100}, {128,44100}] doesn't need trimming
[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::Decode: AudioTrimmer::Decode
[Child 37261: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::PrepareTrimmers: sample[{128,44100},{256,44100}] no trimming information
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=2902µs ; mTime=2902µs ; mTimecode=5804µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=2902µs ; mTime=2902µs ; mTimecode=5804µs
[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37261: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::HandleDecodedResult: decoded buffer [{128,44100}, {256,44100}] doesn't need trimming
[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::Decode: AudioTrimmer::Decode
[Child 37261: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::PrepareTrimmers: sample[{256,44100},{384,44100}] no trimming information
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=2902µs ; mTime=5804µs ; mTimecode=8707µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=2902µs ; mTime=5804µs ; mTimecode=8707µs
[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37261: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::HandleDecodedResult: decoded buffer [{256,44100}, {384,44100}] doesn't need trimming
[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::Decode: AudioTrimmer::Decode
[Child 37261: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::PrepareTrimmers: sample[{384,44100},{960,44100}] no trimming information
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=13061µs ; mTime=8707µs ; mTimecode=21768µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=13061µs ; mTime=8707µs ; mTimecode=21768µs
[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37261: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::HandleDecodedResult: decoded buffer [{384,44100}, {960,44100}] doesn't need trimming
[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::Decode: AudioTrimmer::Decode

[snip repeating pattern]

[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::Decode: AudioTrimmer::Decode
[Child 37261: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::PrepareTrimmers: sample[{86848,44100},{87872,44100}] no trimming information
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=1969342µs ; mTimecode=1992562µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=1969342µs ; mTimecode=1992562µs
[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37261: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::HandleDecodedResult: decoded buffer [{86848,44100}, {87872,44100}] doesn't need trimming
[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::Decode: AudioTrimmer::Decode
[Child 37261: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::PrepareTrimmers: sample[{87872,44100},{88896,44100}] no trimming information
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=1992562µs ; mTimecode=2015782µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=1992562µs ; mTimecode=2015782µs
[Child 37261: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37261: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::HandleDecodedResult: decoded buffer [{87872,44100}, {88896,44100}] doesn't need trimming
[Child 37305: Main Thread]: D/PlatformDecoderModule PDMInitializer, Init PDMs in Content process
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[RDD 37216: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/av1'
[RDD 37216: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'video/av1'
libva info: VA-API version 1.22.0
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
libva info: Found init function __vaDriverInit_1_0
libva error: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
libva info: va_openDriver() returns 1
[RDD 37216: MediaSupervisor #1]: D/PlatformDecoderModule FFMPEG:   vaInitialize failed.
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/vp9
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37264: Main Thread]: D/PlatformDecoderModule FFMPEG: version: 0x100, macro: 61, micro: 100, isFFMpeg: yes
[Child 37264: Main Thread]: D/PlatformDecoderModule FFVPX: Link result: Success
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/opus
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/avc
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #2]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #2]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #2]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: Main Thread]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #1]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #1]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #1]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #2]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #2]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #2]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #3]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #1]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #1]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #1]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #4]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #4]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #3]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #3]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #3]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #2]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/mp4a-latm
[Child 37305: MediaSupervisor #2]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/mp4a-latm
[Utility 37485: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder rejects requested type 'audio/mp4a-latm'
[Utility 37485: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mp4a-latm'
[Utility 37485: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mp4a-latm'
[Utility 37485: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder rejects requested type 'audio/mp4a-latm'
[Utility 37485: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mp4a-latm'
[Utility 37485: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mp4a-latm'
[Utility 37485: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder rejects requested type 'audio/mp4a-latm'
[Utility 37485: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mp4a-latm'
[Utility 37485: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mp4a-latm'
[Utility 37485: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder rejects requested type 'audio/mp4a-latm'
[Utility 37485: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mp4a-latm'
[Utility 37485: MediaSupervisor #1]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/mp4a-latm'
[Child 37305: RemVidChild]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f05b2763160] ::RemoteMediaDataDecoder: 7f05b2763160 is created
[Child 37305: RemVidChild]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f05b27631f0] ::RemoteMediaDataDecoder: 7f05b27631f0 is created
[Child 37305: RemVidChild]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f05b2763280] ::RemoteMediaDataDecoder: 7f05b2763280 is created
[Child 37305: RemVidChild]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f05b2763310] ::RemoteMediaDataDecoder: 7f05b2763310 is created
[Child 37305: RemVidChild]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f05b2763160] ::operator(): 7f05b2763160 RemoteDecoderChild has been initialized - description: ffmpeg audio decoder (Utility Generic remote), process: utility+audioDecoder_Generic, codec: aac
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{0,44100},{1024,44100}] no trimming information
[Child 37305: RemVidChild]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f05b27631f0] ::operator(): 7f05b27631f0 RemoteDecoderChild has been initialized - description: ffmpeg audio decoder (Utility Generic remote), process: utility+audioDecoder_Generic, codec: aac
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=0µs ; mTimecode=0µs
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{0,44100},{1024,44100}] no trimming information
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=0µs ; mTimecode=0µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=0µs ; mTimecode=0µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=0µs ; mTimecode=0µs
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{0,44100}, {1024,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{0,44100}, {1024,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{1024,44100},{2048,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{1024,44100},{2048,44100}] no trimming information
[Child 37305: RemVidChild]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f05b2763280] ::operator(): 7f05b2763280 RemoteDecoderChild has been initialized - description: ffmpeg audio decoder (Utility Generic remote), process: utility+audioDecoder_Generic, codec: aac
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=23219µs ; mTimecode=23219µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=23219µs ; mTimecode=23219µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=23219µs ; mTimecode=23219µs
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=23219µs ; mTimecode=23219µs
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{0,44100},{1024,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{1024,44100}, {2048,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{1024,44100}, {2048,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=0µs ; mTimecode=0µs
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{2048,44100},{3072,44100}] no trimming information
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=0µs ; mTimecode=0µs
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{2048,44100},{3072,44100}] no trimming information
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=46439µs ; mTimecode=46439µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=46439µs ; mTimecode=46439µs
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{0,44100}, {1024,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{2048,44100}, {3072,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=46439µs ; mTimecode=46439µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=46439µs ; mTimecode=46439µs
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{2048,44100}, {3072,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{1024,44100},{2048,44100}] no trimming information
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{3072,44100},{4096,44100}] no trimming information
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{3072,44100},{4096,44100}] no trimming information
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=23219µs ; mTimecode=23219µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=23219µs ; mTimecode=23219µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=69659µs ; mTimecode=69659µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=69659µs ; mTimecode=69659µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=69659µs ; mTimecode=69659µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=69659µs ; mTimecode=69659µs
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{1024,44100}, {2048,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{3072,44100}, {4096,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{3072,44100}, {4096,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{2048,44100},{3072,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{4096,44100},{5120,44100}] no trimming information
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{4096,44100},{5120,44100}] no trimming information
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=46439µs ; mTimecode=46439µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=92879µs ; mTimecode=92879µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=92879µs ; mTimecode=92879µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=46439µs ; mTimecode=46439µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=92879µs ; mTimecode=92879µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=92879µs ; mTimecode=92879µs
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{4096,44100}, {5120,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{2048,44100}, {3072,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{4096,44100}, {5120,44100}] doesn't need trimming
[Child 37305: RemVidChild]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f05b2763310] ::operator(): 7f05b2763310 RemoteDecoderChild has been initialized - description: ffmpeg audio decoder (Utility Generic remote), process: utility+audioDecoder_Generic, codec: aac
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{3072,44100},{4096,44100}] no trimming information
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{5120,44100},{6144,44100}] no trimming information
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::PrepareTrimmers: sample[{0,44100},{1024,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{5120,44100},{6144,44100}] no trimming information
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=69659µs ; mTimecode=69659µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=69659µs ; mTimecode=69659µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=116099µs ; mTimecode=116099µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=116099µs ; mTimecode=116099µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=0µs ; mTimecode=0µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=0µs ; mTimecode=0µs
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{3072,44100}, {4096,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=116099µs ; mTimecode=116099µs
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=116099µs ; mTimecode=116099µs
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{5120,44100}, {6144,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{6144,44100},{7168,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{4096,44100},{5120,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: decoded buffer [{0,44100}, {1024,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{5120,44100}, {6144,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=139319µs ; mTimecode=139319µs
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Decode: AudioTrimmer::Decode
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=139319µs ; mTimecode=139319µs
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::PrepareTrimmers: sample[{1024,44100},{2048,44100}] no trimming information
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=92879µs ; mTimecode=92879µs
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=92879µs ; mTimecode=92879µs
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{6144,44100},{7168,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=23219µs ; mTimecode=23219µs
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{4096,44100}, {5120,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=23219µs ; mTimecode=23219µs
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{6144,44100}, {7168,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=139319µs ; mTimecode=139319µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=139319µs ; mTimecode=139319µs
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: decoded buffer [{1024,44100}, {2048,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{6144,44100}, {7168,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{5120,44100},{6144,44100}] no trimming information
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=116099µs ; mTimecode=116099µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=116099µs ; mTimecode=116099µs
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{5120,44100}, {6144,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{7168,44100},{8192,44100}] no trimming information
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{7168,44100},{8192,44100}] no trimming information
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::PrepareTrimmers: sample[{2048,44100},{3072,44100}] no trimming information
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=162539µs ; mTimecode=162539µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=162539µs ; mTimecode=162539µs
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{6144,44100},{7168,44100}] no trimming information
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=162539µs ; mTimecode=162539µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=162539µs ; mTimecode=162539µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=46439µs ; mTimecode=46439µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=46439µs ; mTimecode=46439µs
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{7168,44100}, {8192,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=139319µs ; mTimecode=139319µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=139319µs ; mTimecode=139319µs
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{8192,44100},{9216,44100}] no trimming information
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{7168,44100}, {8192,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{8192,44100},{9216,44100}] no trimming information
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=185759µs ; mTimecode=185759µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=185759µs ; mTimecode=185759µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=185759µs ; mTimecode=185759µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=185759µs ; mTimecode=185759µs
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: decoded buffer [{2048,44100}, {3072,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{6144,44100}, {7168,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::PrepareTrimmers: sample[{3072,44100},{4096,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=69659µs ; mTimecode=69659µs
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=69659µs ; mTimecode=69659µs
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{8192,44100}, {9216,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{7168,44100},{8192,44100}] no trimming information
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{8192,44100}, {9216,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=162539µs ; mTimecode=162539µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=162539µs ; mTimecode=162539µs
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: decoded buffer [{3072,44100}, {4096,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{9216,44100},{10240,44100}] no trimming information
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{9216,44100},{10240,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{7168,44100}, {8192,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=208979µs ; mTimecode=208979µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=208979µs ; mTimecode=208979µs
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Decode: AudioTrimmer::Decode
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=208979µs ; mTimecode=208979µs
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::PrepareTrimmers: sample[{4096,44100},{5120,44100}] no trimming information
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=208979µs ; mTimecode=208979µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=92879µs ; mTimecode=92879µs
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=92879µs ; mTimecode=92879µs
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{9216,44100}, {10240,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{8192,44100},{9216,44100}] no trimming information
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{9216,44100}, {10240,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=185759µs ; mTimecode=185759µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=185759µs ; mTimecode=185759µs
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{10240,44100},{11264,44100}] no trimming information
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: decoded buffer [{4096,44100}, {5120,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=232199µs ; mTimecode=232199µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=232199µs ; mTimecode=232199µs
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{8192,44100}, {9216,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{10240,44100},{11264,44100}] no trimming information
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{10240,44100}, {11264,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=232199µs ; mTimecode=232199µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=232199µs ; mTimecode=232199µs
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::PrepareTrimmers: sample[{5120,44100},{6144,44100}] no trimming information
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{9216,44100},{10240,44100}] no trimming information
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{10240,44100}, {11264,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=116099µs ; mTimecode=116099µs
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{11264,44100},{12288,44100}] no trimming information
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=116099µs ; mTimecode=116099µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=208979µs ; mTimecode=208979µs
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=255419µs ; mTimecode=255419µs
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: decoded buffer [{5120,44100}, {6144,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=255419µs ; mTimecode=255419µs
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=208979µs ; mTimecode=208979µs
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{11264,44100},{12288,44100}] no trimming information
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::PrepareTrimmers: sample[{6144,44100},{7168,44100}] no trimming information
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=255419µs ; mTimecode=255419µs
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{11264,44100}, {12288,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=255419µs ; mTimecode=255419µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=139319µs ; mTimecode=139319µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=139319µs ; mTimecode=139319µs
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{11264,44100}, {12288,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: decoded buffer [{6144,44100}, {7168,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{9216,44100}, {10240,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{12288,44100},{13312,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{12288,44100},{13312,44100}] no trimming information
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::PrepareTrimmers: sample[{7168,44100},{8192,44100}] no trimming information
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{10240,44100},{11264,44100}] no trimming information
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=278639µs ; mTimecode=278639µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=278639µs ; mTimecode=278639µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=278639µs ; mTimecode=278639µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=278639µs ; mTimecode=278639µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=162539µs ; mTimecode=162539µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=162539µs ; mTimecode=162539µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=232199µs ; mTimecode=232199µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=232199µs ; mTimecode=232199µs
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{12288,44100}, {13312,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{12288,44100}, {13312,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: decoded buffer [{7168,44100}, {8192,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{10240,44100}, {11264,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{13312,44100},{14336,44100}] no trimming information
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{13312,44100},{14336,44100}] no trimming information
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::PrepareTrimmers: sample[{8192,44100},{9216,44100}] no trimming information
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=301859µs ; mTimecode=301859µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=185759µs ; mTimecode=185759µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=185759µs ; mTimecode=185759µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=301859µs ; mTimecode=301859µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=301859µs ; mTimecode=301859µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=301859µs ; mTimecode=301859µs
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{11264,44100},{12288,44100}] no trimming information
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=255419µs ; mTimecode=255419µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=255419µs ; mTimecode=255419µs
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{13312,44100}, {14336,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: decoded buffer [{8192,44100}, {9216,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{11264,44100}, {12288,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{13312,44100}, {14336,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{14336,44100},{15360,44100}] no trimming information
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::PrepareTrimmers: sample[{9216,44100},{10240,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{14336,44100},{15360,44100}] no trimming information
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=325079µs ; mTimecode=325079µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=325079µs ; mTimecode=325079µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=208979µs ; mTimecode=208979µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=208979µs ; mTimecode=208979µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=325079µs ; mTimecode=325079µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=325079µs ; mTimecode=325079µs
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{14336,44100}, {15360,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{12288,44100},{13312,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{14336,44100}, {15360,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: decoded buffer [{9216,44100}, {10240,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=278639µs ; mTimecode=278639µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=278639µs ; mTimecode=278639µs
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{15360,44100},{16384,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::PrepareTrimmers: sample[{10240,44100},{11264,44100}] no trimming information
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{15360,44100},{16384,44100}] no trimming information
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{12288,44100}, {13312,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{13312,44100},{14336,44100}] no trimming information
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=232199µs ; mTimecode=232199µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=232199µs ; mTimecode=232199µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=348299µs ; mTimecode=348299µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=348299µs ; mTimecode=348299µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=348299µs ; mTimecode=348299µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=348299µs ; mTimecode=348299µs
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=301859µs ; mTimecode=301859µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=301859µs ; mTimecode=301859µs
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: decoded buffer [{10240,44100}, {11264,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{15360,44100}, {16384,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::PrepareTrimmers: sample[{11264,44100},{12288,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{15360,44100}, {16384,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{16384,44100},{17408,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{13312,44100}, {14336,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{16384,44100},{17408,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{14336,44100},{15360,44100}] no trimming information
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=255419µs ; mTimecode=255419µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=255419µs ; mTimecode=255419µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=371519µs ; mTimecode=371519µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=371519µs ; mTimecode=371519µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=371519µs ; mTimecode=371519µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=371519µs ; mTimecode=371519µs
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=325079µs ; mTimecode=325079µs
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: decoded buffer [{11264,44100}, {12288,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=325079µs ; mTimecode=325079µs
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{16384,44100}, {17408,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{17408,44100},{18432,44100}] no trimming information
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::PrepareTrimmers: sample[{12288,44100},{13312,44100}] no trimming information
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{16384,44100}, {17408,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{14336,44100}, {15360,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{17408,44100},{18432,44100}] no trimming information
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{15360,44100},{16384,44100}] no trimming information
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=394739µs ; mTimecode=394739µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=394739µs ; mTimecode=394739µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=278639µs ; mTimecode=278639µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=278639µs ; mTimecode=278639µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=394739µs ; mTimecode=394739µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=394739µs ; mTimecode=394739µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=348299µs ; mTimecode=348299µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=348299µs ; mTimecode=348299µs
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{17408,44100}, {18432,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: decoded buffer [{12288,44100}, {13312,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{15360,44100}, {16384,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #1]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{17408,44100}, {18432,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::PrepareTrimmers: sample[{13312,44100}, {14336,44100}] has trimming info ([{13312,44100}, {14336,44100}]
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{16384,44100},{17408,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{18432,44100},{19456,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{18432,44100},{19456,44100}] no trimming information
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=301859µs ; mTimecode=301859µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=301859µs ; mTimecode=301859µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=417959µs ; mTimecode=417959µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=417959µs ; mTimecode=417959µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=417959µs ; mTimecode=417959µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=417959µs ; mTimecode=417959µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=371519µs ; mTimecode=371519µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=371519µs ; mTimecode=371519µs
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::HandleDecodedResult: Trimming sample[{13312,44100},{14336,44100}] to [{13312,44100},{14336,44100}]
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{16384,44100}, {17408,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{18432,44100}, {19456,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{18432,44100}, {19456,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05ba586050] ::Flush: Flushing
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{17408,44100},{18432,44100}] no trimming information
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=394739µs ; mTimecode=394739µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=394739µs ; mTimecode=394739µs
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{19456,44100},{20480,44100}] no trimming information
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{19456,44100},{20480,44100}] no trimming information
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=441179µs ; mTimecode=441179µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=441179µs ; mTimecode=441179µs
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=441179µs ; mTimecode=441179µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=441179µs ; mTimecode=441179µs
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{17408,44100}, {18432,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #1]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f05b2763310] ::~RemoteMediaDataDecoder: 7f05b2763310 is released
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: decoded buffer [{19456,44100}, {20480,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::PrepareTrimmers: sample[{20480,44100}, {21504,44100}] has trimming info ([{20480,44100}, {21504,44100}]
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{19456,44100}, {20480,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=464399µs ; mTimecode=464399µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=464399µs ; mTimecode=464399µs
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{18432,44100},{19456,44100}] no trimming information
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::HandleDecodedResult: Trimming sample[{20480,44100},{21504,44100}] to [{20480,44100},{21504,44100}]
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=417959µs ; mTimecode=417959µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=417959µs ; mTimecode=417959µs
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{18432,44100}, {19456,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2dd90] ::Flush: Flushing
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{20480,44100},{21504,44100}] no trimming information
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{19456,44100},{20480,44100}] no trimming information
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=464399µs ; mTimecode=464399µs
[Utility 37485: MediaPDecoder #4]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=464399µs ; mTimecode=464399µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=441179µs ; mTimecode=441179µs
[Utility 37485: MediaPDecoder #2]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=441179µs ; mTimecode=441179µs
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #3]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: decoded buffer [{19456,44100}, {20480,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f05b2763160] ::~RemoteMediaDataDecoder: 7f05b2763160 is released
[Child 37305: MediaPDecoder #4]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #4]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::PrepareTrimmers: sample[{20480,44100}, {21504,44100}] has trimming info ([{20480,44100}, {21504,44100}]
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{20480,44100}, {21504,44100}] doesn't need trimming
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=464399µs ; mTimecode=464399µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=464399µs ; mTimecode=464399µs
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::HandleDecodedResult: Trimming sample[{20480,44100},{21504,44100}] to [{20480,44100},{21504,44100}]
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{21504,44100},{22528,44100}] no trimming information
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d980] ::Flush: Flushing
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=487619µs ; mTimecode=487619µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=487619µs ; mTimecode=487619µs
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{21504,44100}, {22528,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{22528,44100},{23552,44100}] no trimming information
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=510839µs ; mTimecode=510839µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=510839µs ; mTimecode=510839µs
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f05b2763280] ::~RemoteMediaDataDecoder: 7f05b2763280 is released
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: decoded buffer [{22528,44100}, {23552,44100}] doesn't need trimming
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::PrepareTrimmers: sample[{23552,44100}, {24576,44100}] has trimming info ([{23552,44100}, {24576,44100}]
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=534058µs ; mTimecode=534058µs
[Utility 37485: MediaPDecoder #3]: V/PlatformDecoderModule ProcessDecode: mDuration=23219µs ; mTime=534058µs ; mTimecode=534058µs
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::HandleDecodedResult: Trimming sample[{23552,44100},{24576,44100}] to [{23552,44100},{24576,44100}]
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b9d2d7e0] ::Flush: Flushing
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f05b27631f0] ::~RemoteMediaDataDecoder: 7f05b27631f0 is released
[Child 37305: MediaSupervisor #4]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: MediaSupervisor #4]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: MediaSupervisor #4]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/opus
[Child 37305: MediaSupervisor #4]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/opus
[Child 37305: MediaSupervisor #4]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/opus
[Child 37305: MediaSupervisor #2]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: MediaSupervisor #2]: D/PlatformDecoderModule Sandbox RDD decoder supports requested type video/av1
[Child 37305: MediaSupervisor #2]: D/PlatformDecoderModule Sandbox RDD decoder rejects requested type audio/opus
[Child 37305: MediaSupervisor #2]: D/PlatformDecoderModule Sandbox Utility Generic decoder supports requested type audio/opus
[Utility 37485: MediaSupervisor #2]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/opus'
[Utility 37485: MediaSupervisor #2]: D/PlatformDecoderModule FFmpeg decoder supports requested type 'audio/opus'
[Child 37305: RemVidChild]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f05b05fb3a0] ::RemoteMediaDataDecoder: 7f05b05fb3a0 is created
[Child 37305: RemVidChild]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f05b05fb3a0] ::operator(): 7f05b05fb3a0 RemoteDecoderChild has been initialized - description: ffvpx audio decoder (Utility Generic remote), process: utility+audioDecoder_Generic, codec: opus
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b2bb4710] ::Decode: AudioTrimmer::Decode
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b2bb4710] ::PrepareTrimmers: sample[{0,1000000},{21000,1000000}] no trimming information
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=21000µs ; mTime=0µs ; mTimecode=0µs
[Utility 37485: MediaPDecoder #1]: V/PlatformDecoderModule ProcessDecode: mDuration=21000µs ; mTime=0µs ; mTimecode=0µs
[Child 37305: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f05b2bb4710] ::HandleDecodedResult: HandleDecodedResults: 1 decoded data, 1 trimmers
[Child 37305: MediaPDecoder #2]: V/PlatformDecoderModule AudioTrimmer[7f05b2bb4710] ::HandleDecodedResult: decoded buffer [{0,1000000}, {648,48000}] doesn't need trimming
[Child 37261: MediaPDecoder #2]: D/PlatformDecoderModule AudioTrimmer[7f4a09ac6c80] ::Flush: Flushing
[Child 37261: MediaPDecoder #2]: D/PlatformDecoderModule RemoteMediaDataDecoder[7f4a09614820] ::~RemoteMediaDataDecoder: 7f4a09614820 is released
^C
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
```
